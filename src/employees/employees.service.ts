import { Injectable } from '@nestjs/common';
import {Prisma} from '@prisma/client';
import { DatabaseService } from 'src/database/database.service';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Employee } from './entities/employee.entity';

export class CreateEmployeeDto {
  name: string;
  email: string;
  role?: 'INTERN' | 'ENGINEER' | 'ADMIN';
}

@Injectable()
export class EmployeesService {

  constructor(private readonly databaseService: DatabaseService, //adaugam si TypeOrm prin injectrepo
    @InjectRepository(Employee)
    private readonly employeeRepo: Repository<Employee>
  ) {}

  async create(createEmployeeDto: Prisma.EmployeeCreateInput) {
    return this.databaseService.employee.create({
      data:createEmployeeDto
    })

    // TypeORM
    // const emp = this.employeeRepo.create(createEmployeeDto as any);
    // return this.employeeRepo.save(emp);
  }

  async findAll(role? : 'INTERN' | 'ENGINEER' | 'ADMIN') {
    if(role) return this.databaseService.employee.findMany({
      where: {
        role:role //sau role,
      }
    })
    return this.databaseService.employee.findMany()
  }

  async findOne(id: number) {
    return this.databaseService.employee.findUnique({
      where:{
        id: id
      }
    })
  }

  async update(id: number, updateEmployeeDto: Prisma.EmployeeUpdateInput) {
    return this.databaseService.employee.update({
      where:{
        id,
      },
      data: updateEmployeeDto,
    })
  }

  async remove(id: number) {
    return this.databaseService.employee.delete({
      where:{
        id: id
      }
    })
  }
}
